# Page patterns

For master, beneficiary, payment and GRM. Import paths assume `src/app/pages/<area>/<page>/`. In master, services are at `../../../../services/`.

Contents: [list page](#list-page), [save action](#save-action), [spec](#spec), [API notes](#api-notes)

## List page

`thing-list.ts`

```ts
import { Component, OnInit, inject, signal } from '@angular/core';
import { FormBuilder, ReactiveFormsModule } from '@angular/forms';
import { MenuItem } from 'primeng/api';
import { BreadcrumbModule } from 'primeng/breadcrumb';
import { ButtonModule } from 'primeng/button';
import { FloatLabelModule } from 'primeng/floatlabel';
import { InputTextModule } from 'primeng/inputtext';
import { PaginatorModule, PaginatorState } from 'primeng/paginator';
import { TableModule } from 'primeng/table';
import { GeoSelector } from '../../../components/geo-selector/geo-selector';
import { ApiService } from '../../../services/api.service';
import { GeoLookupService } from '../../../services/geo-lookup.service';

interface ThingRow {
  id: number;
  name: string;
  stateId: number;
}

interface Page<T> {
  content: T[];
  totalElements: number;
}

@Component({
  selector: 'app-thing-list',
  imports: [
    ReactiveFormsModule,
    BreadcrumbModule,
    ButtonModule,
    FloatLabelModule,
    InputTextModule,
    PaginatorModule,
    TableModule,
    GeoSelector,
  ],
  templateUrl: './thing-list.html',
})
export class ThingList implements OnInit {
  private readonly api = inject(ApiService);
  private readonly fb = inject(FormBuilder);
  protected readonly geo = inject(GeoLookupService);

  readonly rows = signal<ThingRow[]>([]);
  readonly total = signal(0);
  readonly loading = signal(false);
  readonly failed = signal(false);
  readonly page = signal(0); // 0-based, as the backend expects
  readonly size = signal(10);

  readonly breadcrumbHome: MenuItem = { icon: 'fas fa-home', routerLink: '/dashboard' };
  readonly breadcrumbItems: MenuItem[] = [{ label: 'Thing List' }];

  readonly searchForm = this.fb.group({
    name: [''],
    state: [null as string | null],
    county: [null as string | null],
  });

  private latestRequest = 0;

  async ngOnInit(): Promise<void> {
    await this.geo.load();
    await this.load();
  }

  search(): Promise<void> {
    this.page.set(0); // a new search always starts on the first page
    return this.load();
  }

  reset(): Promise<void> {
    this.searchForm.reset({ name: '' });
    return this.search();
  }

  onPageChange(event: PaginatorState): Promise<void> {
    this.page.set(event.page ?? 0);
    this.size.set(event.rows ?? this.size());
    return this.load();
  }

  private async load(): Promise<void> {
    const request = ++this.latestRequest;
    const { name, state, county } = this.searchForm.getRawValue();
    this.loading.set(true);
    this.failed.set(false);
    try {
      const res = await this.api.POST<Page<ThingRow>>(
        `api/thing/list?page=${this.page()}&size=${this.size()}`,
        { name: name?.trim() || null, stateId: state ?? null, countyId: county ?? null },
      );
      if (request !== this.latestRequest) return; // a newer search replaced this one
      this.rows.set(res.data?.content ?? []);
      this.total.set(res.data?.totalElements ?? 0);
    } catch (error) {
      if (request !== this.latestRequest) return;
      console.error('Failed to load things', error);
      this.rows.set([]);
      this.total.set(0);
      this.failed.set(true); // an error must not look like "no results"
    } finally {
      if (request === this.latestRequest) this.loading.set(false);
    }
  }
}
```

`thing-list.html`

```html
<div class="breadcrumb-wrapper">
  <p-breadcrumb [model]="breadcrumbItems" [home]="breadcrumbHome" class="w-100" />
</div>

<form class="card p-3 mb-2" [formGroup]="searchForm" (ngSubmit)="search()">
  <div class="row g-3">
    <div class="col-md-3">
      <p-floatlabel variant="on">
        <input pInputText id="thing-name" class="w-100" formControlName="name" />
        <label for="thing-name">Name</label>
      </p-floatlabel>
    </div>
    <geo-selector [form]="searchForm" valueMode="id" depth="COUNTY" />
  </div>
  <div class="d-flex justify-content-end gap-2 mt-3">
    <p-button type="button" label="Reset" severity="secondary" size="small" (onClick)="reset()" [disabled]="loading()" />
    <p-button type="submit" label="Search" size="small" [loading]="loading()" />
  </div>
</form>

<p-table [value]="rows()" dataKey="id" [loading]="loading()" [scrollable]="true" size="small">
  <ng-template pTemplate="header">
    <tr>
      <th>Serial</th>
      <th>Name</th>
      <th>State</th>
    </tr>
  </ng-template>
  <ng-template pTemplate="body" let-row let-i="rowIndex">
    <tr>
      <td>{{ page() * size() + i + 1 }}</td>
      <td>{{ row.name }}</td>
      <td>{{ geo.nameOf('STATE', row.stateId) }}</td>
    </tr>
  </ng-template>
  <ng-template pTemplate="emptymessage">
    <tr>
      <td colspan="3" class="text-center py-4 text-muted">
        {{ failed() ? 'Could not load the list. Please try again.' : 'No records found.' }}
      </td>
    </tr>
  </ng-template>
</p-table>

<p-paginator
  [rows]="size()"
  [totalRecords]="total()"
  [first]="page() * size()"
  [rowsPerPageOptions]="[10, 25, 50]"
  (onPageChange)="onPageChange($event)"
/>
```

`(ngSubmit)` already searches on Enter in text fields. To search from a closed dropdown too, put the app's directive on the `<form>` (named in `CLAUDE.md`) and change Search to a plain button calling `search()`, so one key press can't search twice.

## Save action

```ts
readonly saving = signal(false);

async approve(id: number): Promise<void> {
  if (this.saving()) return;
  const answer = await Swal.fire({
    title: 'Approve this request?',
    icon: 'question',
    showCancelButton: true,
    confirmButtonText: 'Approve',
  });
  if (!answer.isConfirmed) return;

  this.saving.set(true);
  try {
    await this.api.POST(`api/thing/${id}/approve`, {});
    await Swal.fire({ icon: 'success', title: 'Approved' });
  } catch (error) {
    const message = axios.isAxiosError(error) ? error.response?.data?.message : undefined;
    await Swal.fire({ icon: 'error', title: 'Not approved', text: message ?? 'Please try again.' });
  } finally {
    this.saving.set(false);
  }
}
```

Use what the neighbouring pages use for messages: SweetAlert (`Swal`) or a PrimeNG toast (`MessageService` plus a `<p-toast>` on the page). A `Swal` opened over a PrimeNG dialog can hide behind it; payment passes `customClass: { container: 'high-z-index-swal' }`.

## Spec

Every spec needs `provideZonelessChangeDetection()`, or it fails with `NG0908`. `fakeAsync` and `tick` need Zone.js, so don't use them: await promises and `fixture.whenStable()`.

```ts
import { provideZonelessChangeDetection } from '@angular/core';
import { ComponentFixture, TestBed } from '@angular/core/testing';
import { provideNoopAnimations } from '@angular/platform-browser/animations';
import { provideRouter } from '@angular/router';
import { ApiService } from '../../../services/api.service';
import { GeoLookupService } from '../../../services/geo-lookup.service';
import { ThingList } from './thing-list';

describe('ThingList', () => {
  let fixture: ComponentFixture<ThingList>;
  let api: jasmine.SpyObj<ApiService>;

  beforeEach(async () => {
    api = jasmine.createSpyObj<ApiService>('ApiService', ['GET', 'POST']);
    api.POST.and.resolveTo({ data: { content: [{ id: 1, name: 'First', stateId: 1 }], totalElements: 1 } } as any);

    await TestBed.configureTestingModule({
      imports: [ThingList],
      providers: [
        provideZonelessChangeDetection(),
        provideNoopAnimations(),
        provideRouter([]),
        { provide: ApiService, useValue: api },
      ],
    }).compileComponents();
    spyOn(TestBed.inject(GeoLookupService), 'load').and.resolveTo();

    fixture = TestBed.createComponent(ThingList);
    fixture.detectChanges(); // runs ngOnInit
    await new Promise(resolve => setTimeout(resolve)); // let the mocked calls settle
    await fixture.whenStable();
  });

  it('shows the loaded rows', () => {
    expect(fixture.nativeElement.textContent).toContain('First');
  });

  it('searches from the first page', async () => {
    await fixture.componentInstance.onPageChange({ page: 3, rows: 10 });
    await fixture.componentInstance.search();
    expect(api.POST.calls.mostRecent().args[0]).toContain('page=0');
  });

  it('says so when loading fails', async () => {
    spyOn(console, 'error');
    api.POST.and.rejectWith(new Error('500'));
    await fixture.componentInstance.search();
    await fixture.whenStable();
    expect(fixture.nativeElement.textContent).toContain('Could not load the list');
  });
});
```

## API notes

- `GET`, `POST` and the rest return an axios response: the body is `res.data`. Many endpoints wrap it again (`res.data.data`); lists usually give `res.data.content` and `res.data.totalElements`.
- Some endpoints answer HTTP 200 and report failure in the body (`code`, `status`, `operationResult`). Copy how existing calls to the same endpoint decide success.
- Error text is usually `error.response?.data?.message`, sometimes `.detail`.
- `POST_FORM` joins base and path as plain text, so the slash matters: no leading `/` on the main API. Except in payment, it is raw `fetch`, so HTTP errors do **not** throw and 401 doesn't start sign-in. Check the result.
- File download: pass `{ responseType: 'blob' }` as `config`, and revoke the object URL afterwards.

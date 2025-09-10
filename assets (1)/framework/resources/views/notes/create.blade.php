@extends('layouts.app')
@section('extra_css')
<link rel="stylesheet" href="{{asset('assets/css/bootstrap-datepicker.min.css')}}">
@endsection
@section("breadcrumb")
<li class="breadcrumb-item"><a href="{{ route('notes.index')}}">@lang('fleet.notes')</a></li>
<li class="breadcrumb-item active">@lang('fleet.add_note')</li>
@endsection
@section('content')
<div class="row">
  <div class="col-md-12">
    <div class="card card-success">
      <div class="card-header">
        <h3 class="card-title">@lang('fleet.create_note')</h3>
      </div>

      <div class="card-body">
        @if (count($errors) > 0)
        <div class="alert alert-danger">
          <ul>
            @foreach ($errors->all() as $error)
            <li>{{ $error }}</li>
            @endforeach
          </ul>
        </div>
        @endif

        {!! Form::open(['route' => 'notes.store','method'=>'post']) !!}
        {!! Form::hidden('user_id',Auth::user()->id)!!}

        <div class="row">
          <div class="col-md-6">
            <div class="form-group">
              {!! Form::label('vehicle_id',__('Gender'), ['class' => 'form-label']) !!}
              <select id="vehicle_id" name="vehicle_id" class="form-control" required>
                <option value="Male">Male</option>
                <option value="Female">Female</option>
                <option value="Other">Other</option>
              </select>
            </div>
            <div class="form-group">
              {!! Form::label('customer_id',__('Village'), ['class' => 'form-label']) !!}
              <select id="customer_id" name="customer_id" class="form-control" required>
                  <option value="Akaltari">Akaltari</option>
                  <option value="Amaldiha">Amaldiha</option>
                  <option value="Baima">Baima</option>
                  <option value="Basaha">Basaha</option>
                  <option value="Bhojpuri">Bhojpuri</option>
                  <option value="Chakrbhata">Chakrbhata</option>
                  <option value="Dagori">Dagori</option>
                  <option value="Dheka">Dheka</option>
                  <option value="Ghoghara">Ghoghara</option>
                  <option value="Hathani">Hathani</option>
                  <option value="Kadri">Kadri</option>
                  <option value="Lakhram">Lakhram</option>
                  <option value="Madanpur">Madanpur</option>
                  <option value="Manikpur">Manikpur</option>
                  <option value="Mohada">Mohada</option>
              </select>
            </div>
            <div class="form-group">
              {!! Form::label('submitted_on', __('Population'), ['class' => 'form-label']) !!}
              {!! Form::text('population',null,['class'=>'form-control','required']) !!}
              <input type="hidden" name="submitted_on" value="2025-04-29">
            </div>
          </div>
          <div class="col-md-6">
            <div class="form-group">
              {!! Form::label('status',__('Block/Tehsil'), ['class' => 'form-label']) !!}
               <select id="customer_id" name="status" class="form-control" required>
                    <option value="Belha">Belha</option>
                    <option value="Kota">Kota</option>
                    <option value="Masturi">Masturi</option>
                    <option value="Takhatpur">Takhatpur</option>
                </select>
            </div>
            <div class="form-group">
              {!! Form::label('note',__('Age'), ['class' => 'form-label']) !!}
               <select id="customer_id" name="note" class="form-control" required>
                    <option value="<18">Less than 18</option>
                    <option value="18-60">18-60</option>
                    <option value=">60">Greater than 60</option>
                </select>
            </div>
          </div>
        </div>
        <div class="row">
          <div class="col-md-12">
            {!! Form::submit(__('Add Population'), ['class' => 'btn btn-success']) !!}
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

@endsection

@section("script")
<script type="text/javascript">
  $(document).ready(function() {
  //$('#vehicle_id').select2({placeholder: "@lang('fleet.selectVehicle')"});
  //$('#customer_id').select2({placeholder: "@lang('fleet.person_incharge')"});

  // $('#submitted_on').datepicker({
  //   autoclose: true,
  //   format: 'yyyy-mm-dd'
  // });

});
</script>
@endsection
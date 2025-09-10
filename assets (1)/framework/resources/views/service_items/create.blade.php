@extends("layouts.app")
@section('extra_css')
<style type="text/css">
  /* The switch - the box around the slider */
  .switch {
    position: relative;
    display: inline-block;
    width: 60px;
    height: 34px;
  }

  /* Hide default HTML checkbox */
  .switch input {
    display: none;
  }

  /* The slider */
  .slider {
    position: absolute;
    cursor: pointer;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background-color: #ccc;
    -webkit-transition: .4s;
    transition: .4s;
  }

  .slider:before {
    position: absolute;
    content: "";
    height: 26px;
    width: 26px;
    left: 4px;
    bottom: 4px;
    background-color: white;
    -webkit-transition: .4s;
    transition: .4s;
  }

  input:checked+.slider {
    background-color: #2196F3;
  }

  input:focus+.slider {
    box-shadow: 0 0 1px #2196F3;
  }

  input:checked+.slider:before {
    -webkit-transform: translateX(26px);
    -ms-transform: translateX(26px);
    transform: translateX(26px);
  }

  /* Rounded sliders */
  .slider.round {
    border-radius: 34px;
  }

  .slider.round:before {
    border-radius: 50%;
  }
</style>
@endsection
@section("breadcrumb")
<li class="breadcrumb-item"><a href="{{ route('service-item.index')}}">@lang('fleet.serviceItems')</a></li>
<li class="breadcrumb-item active">@lang('fleet.add_service_item')</li>
@endsection
@section('content')
<div class="row">
  <div class="col-md-12">
    {!! Form::open(['route' => 'service-item.store','method'=>'post']) !!}
    {!! Form::hidden('user_id',Auth::user()->id)!!}
    <div class="card card-success">
      <div class="card-header">
        <h3 class="card-title">
          @lang('fleet.create_service_item')
        </h3>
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

        <div class="row">
          <div class="col-md-4">
              <div class="form-group">
                  {!! Form::label('status',__('District'), ['class' => 'form-label']) !!}
                    <select id="customer_id" name="status" class="form-control" required>
                        <option value="Bilaspur">Bilaspur</option>
                        <option value="Korba">Korba</option>
                        <option value="Kankane">Kankane</option>
                        <option value="Jaspur">Jaspur</option>
                    </select>
                </div>
              </div>
          <div class="col-md-4">
              <div class="form-group">
                  {!! Form::label('status',__('Block/Tehsil'), ['class' => 'form-label']) !!}
                    <select id="customer_id" name="status" class="form-control" required>
                        <option value="Belha">Belha</option>
                        <option value="Kota">Kota</option>
                        <option value="Masturi">Masturi</option>
                        <option value="Takhatpur">Takhatpur</option>
                    </select>
                </div>
              </div>

          <div class="col-md-4">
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
          </div>
        </div>


        <div class="row">
          <div class="col-md-12">
            {!! Form::label('description', __('Employee Name'), ['class' => 'col-md-2 control-label']) !!}

            <div class="col-md-10">
              {!! Form::text('description', null,['class' => 'form-control','required']) !!}
              <br />
            </div>
          </div>
        </div>

        <div class="row">
          <div class="col-md-12">
            {!! Form::label('description', __('Position'), ['class' => 'col-md-2 control-label']) !!}

            <div class="col-md-10">
              {!! Form::text('time1', null,['class' => 'form-control','required']) !!}
              <br />
            </div>
          </div>
        </div>

        <div class="row">
          <div class="col-md-12">
            {!! Form::label('description', __('Mobile Number'), ['class' => 'col-md-2 control-label']) !!}

            <div class="col-md-10">
              {!! Form::text('meter1', null,['class' => 'form-control','required']) !!}
              <br />
            </div>
          </div>
        </div>

        
        <div class="col-md-12">
          {!! Form::submit(__('fleet.save'), ['class' => 'btn btn-success']) !!}
        </div>
      </div>
      {!! Form::close() !!}
    </div>
  </div>
</div>
@endsection

@section('script')
<script type="text/javascript">
  $('#time1').on('change',function(){
    $("#chk1").prop('checked',true);
  });

  $('#time2').on('change',function(){
    $("#chk3").prop('checked',true);
  });

  $('#meter1').on('change',function(){
    $("#chk2").prop('checked',true);
  });

  $('#meter2').on('change',function(){
    $("#chk4").prop('checked',true);
  });

</script>
@endsection
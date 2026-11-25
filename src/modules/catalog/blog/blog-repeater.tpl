<div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
  [repeater id="" display_type="news" order="start_time desc" pages="12"]
  <div class="col">
    <article class="card h-100">
      [is_set value="{{post_image}}"]
      [sub_is_set value="{{post_image_alt_tag}}"]
      <img src="[get_asset_file_url id='{{post_image}}']" class="card-img-top" alt="{{post_image_alt_tag}}">
      [/sub_is_set]
      [sub_is_empty value="{{post_image_alt_tag}}"]
      <img src="[get_asset_file_url id='{{post_image}}']" class="card-img-top" alt="{{event_title}}">
      [/sub_is_empty]
      [/is_set]
      <div class="card-body">
        <p class="small text-body-secondary mb-2">[print_date format="F j, Y" timestamp="{{start_time}}"]</p>
        <h2 class="h5 card-title"><a href="{{path}}" class="stretched-link">{{event_title}}</a></h2>
        <p class="card-text">{{post_intro}}</p>
      </div>
    </article>
  </div>
  [/repeater]
</div>
<div class="mt-4">
  [pager_controls]
</div>

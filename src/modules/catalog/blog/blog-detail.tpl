[entry]
<article>
  <h1>{{event_title}}</h1>
  <p class="text-body-secondary">
    [print_date format="F j, Y" timestamp="{{start_time}}"]
    [is_set value="{{post_author}}"]<span aria-hidden="true">&middot;</span> By {{post_author}}[/is_set]
  </p>
  [is_set value="{{post_image}}"]
  [sub_is_set value="{{post_image_alt_tag}}"]
  <img src="[get_asset_file_url id='{{post_image}}']" class="img-fluid mb-4" alt="{{post_image_alt_tag}}">
  [/sub_is_set]
  [sub_is_empty value="{{post_image_alt_tag}}"]
  <img src="[get_asset_file_url id='{{post_image}}']" class="img-fluid mb-4" alt="{{event_title}}">
  [/sub_is_empty]
  [/is_set]
  <p class="lead">{{post_intro}}</p>
  <div>{{post_content}}</div>
</article>
[/entry]

puts "Creating Topics"

topic_education      = Topic.create(name: 'Education')
topic_animal         = Topic.create(name: 'Animal')
topic_environmental  = Topic.create(name: 'Environmental')
topic_environmental  = Topic.create(name: 'Organizations')
topic_community      = Topic.create(name: 'Community')
topic_cause          = Topic.create(name: "Cause")
topic_competition    = Topic.create(name: 'Competition')
topic_creative       = Topic.create(name: 'Creative')
topic_travel         = Topic.create(name: 'Travel')
topic_volunteer      = Topic.create(name: 'Volunteer')
topic_wishes         = Topic.create(name: 'Wishes')
topic_legal          = Topic.create(name: 'Legal')
topic_family         = Topic.create(name: 'Family')

topic_memorial = Topic.create(name: "Memorial")
topic_memorial.subtopics.create([
  { name: 'Suicide' },
  { name: 'Adolescent' },
  { name: 'Spouse' },
  { name: 'Hospice' }
])

topic_medical  = Topic.create(name: 'Medical')
topic_medical.subtopics.create([
  { name: 'Cancer' },
  { name: 'Near Drowning' },
  { name: 'Stroke' },
  { name: 'Disability' },
])

topic_emergency = Topic.create(name: 'Emergency')
topic_emergency.subtopics.create([
  { name: 'Accident' },
  { name: 'Fire' },
  { name: 'Flood' },
  { name: 'Hurricane' },
  { name: 'Tornado' },
  { name: 'Earthquake' },
  { name: 'Tsunami' },
  { name: 'Volcano' },
  { name: 'Blizzard' },
  { name: 'Drought' },
  { name: 'Wildfire' },
  { name: 'Avalanche' },
  { name: 'Landslide' },
])

topic_faith          = Topic.create(name: 'Faith')
topic_faith.subtopics.create([
  { name: 'Judaism' },
  { name: 'Christianity' },
  { name: 'Buddhism' },
  { name: 'Hinduism' },
  { name: 'Islam' },
  { name: 'Sikhism' },
  { name: 'Baháʼí' },
  { name: 'Taoism' },
  { name: 'Shinto' },
  { name: 'Jainism' },
  { name: 'Atheism' },
  { name: 'Agnosticism' },
])

topic_events         = Topic.create(name: 'Events')
topic_events.subtopics.create([
  { name: 'Birthday' },
  { name: 'Potluck' },
  { name: 'Wedding' },
  { name: 'Graduation' },
  { name: 'Reunion' },
  { name: 'Anniversary' },
  { name: 'Holiday' },
])

topic_sports         = Topic.create(name: 'Sports')
topic_sports.subtopics.create([
  { name: 'Baseball' },
  { name: 'Basketball' },
  { name: 'Football' },
  { name: 'Soccer' },
  { name: 'Tennis' },
  { name: 'Golf' },
  { name: 'Hockey' },
  { name: 'Racing' },
  { name: 'Cycling' },
  { name: 'Running' },
  { name: 'Swimming' },
  { name: 'Volleyball' },
  { name: 'Wrestling' },
  { name: 'Martial Arts' },
  { name: 'Boxing' },
  { name: 'Skateboarding' },
  { name: 'Surfing' },
  { name: 'Snowboarding' },
  { name: 'Skiing' },
  { name: 'Skating' },
  { name: 'Gymnastics' },
  { name: 'Dance' },
  { name: 'Cheerleading' },
  { name: 'Track and Field' },
  { name: 'Cross Country' },
  { name: 'Bowling' },
  { name: 'Billiards' },
  { name: 'Fishing' },
  { name: 'Hunting' },
  { name: 'Horseback Riding' },
])

topic_military       = Topic.create(name: 'Military & First Responders')
topic_military.subtopics.create([
  { name: 'Army' },
  { name: 'Navy' },
  { name: 'Air Force' },
  { name: 'Marines' },
  { name: 'Coast Guard' },
  { name: 'National Guard' },
  { name: 'Veterans' },
  { name: 'Firefighters' },
  { name: 'Police' },
  { name: 'EMT' },
  { name: 'Paramedics' },
])

puts "Create Users"
User.create!([
  { email: "jordan@supportnow.org", password: "123123123", first_name: "Jordan", last_name: "Arogeti", is_admin: true },
  { email: "morgan@supportnow.org", password: "123123123", first_name: "Morgan", last_name: "Lopes", is_admin: true },
  { email: "scott@supportnow.org", password: "123123123", first_name: "Scott", last_name: "Arogeti", is_admin: true },
])

puts "Creating Pathways"

Pathway.create!([
  {
    name: 'Default Campaign', 
    description: 'This is the default pathway for campaign setup.',
    pathable_type: 'Campaign',
    pathway_steps_attributes: [
      { name: 'Add Name',           position: 1, partial: 'general/name',           progress_percentage: '10', is_required: true },
      { name: 'Add Description',    position: 2, partial: 'general/description',    progress_percentage: '20', is_required: false },
      { name: 'Add Featured Image', position: 3, partial: 'general/featured_image', progress_percentage: '80', is_required: false },
      { name: 'Add Location',       position: 4, partial: 'general/locations',      progress_percentage: '90', is_required: false },
    ]
  },
  {
    name: 'Grants Workspace', 
    description: 'This is the default pathway for someone who wants to browse grants.',
    pathable_type: 'Workspace',
    pathway_steps_attributes: [
      { name: 'Family Name',        position: 1, partial: 'general/name',        progress_percentage: '10', is_required: true },
      { name: 'Select Your State',  position: 2, partial: 'workspace/locations', progress_percentage: '20', is_required: false },
      { name: 'Select a Diagnosis', position: 3, partial: 'workspace/topics',    progress_percentage: '80', is_required: false },
    ]
  },
])

puts "Creating Topics"
topic_education      = Topic.create(name: 'Education')
topic_animal         = Topic.create(name: 'Animal')
topic_environmental  = Topic.create(name: 'Environmental')
topic_environmental  = Topic.create(name: 'Organizations')
topic_community      = Topic.create(name: 'Community')
topic_competition    = Topic.create(name: 'Competition')
topic_creative       = Topic.create(name: 'Creative')
topic_travel         = Topic.create(name: 'Travel')
topic_volunteer      = Topic.create(name: 'Volunteer')
topic_wishes         = Topic.create(name: 'Wishes')
topic_legal          = Topic.create(name: 'Legal')
topic_family         = Topic.create(name: 'Family')

topic_memorial = Topic.create(name: "Memorial")
topic_memorial.subordinates.create([
  { name: 'Suicide' },
  { name: 'Adolescent' },
  { name: 'Spouse' },
  { name: 'Hospice' }
])

topic_medical  = Topic.create(name: 'Medical')
topic_medical.subordinates.create([
  { name: 'Cancer' },
  { name: 'Near Drowning' },
  { name: 'Stroke' },
  { name: 'Disability' },
])

topic_emergency = Topic.create(name: 'Emergency')
topic_emergency.subordinates.create([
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
topic_faith.subordinates.create([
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
topic_events.subordinates.create([
  { name: 'Birthday' },
  { name: 'Potluck' },
  { name: 'Wedding' },
  { name: 'Graduation' },
  { name: 'Reunion' },
  { name: 'Anniversary' },
  { name: 'Holiday' },
])

topic_sports         = Topic.create(name: 'Sports')
topic_sports.subordinates.create([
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
  { name: 'Pickle Ball' },
])

topic_military       = Topic.create(name: 'Military & First Responders')
topic_military.subordinates.create([
  { name: 'Army' },
  { name: 'Navy' },
  { name: 'Air Force' },
  { name: 'Marines' },
  { name: 'Coast Guard' },
  { name: 'Veterans' },
  { name: 'Firefighters' },
  { name: 'Police' },
  { name: 'EMT' },
  { name: 'Paramedics' },
])

puts "Creating Locations"

location_usa = Location.create(name: 'United States', location_type: :country)
location_usa.subordinates.create([
  { name: 'Alabama', location_type: :state },
  { name: 'Alaska', location_type: :state },
  { name: 'Arizona', location_type: :state },
  { name: 'Arkansas', location_type: :state },
  { name: 'California', location_type: :state },
  { name: 'Colorado', location_type: :state },
  { name: 'Connecticut', location_type: :state },
  { name: 'Delaware', location_type: :state },
  { name: 'Florida', location_type: :state },
  { name: 'Georgia', location_type: :state },
  { name: 'Hawaii', location_type: :state },
  { name: 'Idaho', location_type: :state },
  { name: 'Illinois', location_type: :state },
  { name: 'Indiana', location_type: :state },
  { name: 'Iowa', location_type: :state },
  { name: 'Kansas', location_type: :state },
  { name: 'Kentucky', location_type: :state },
  { name: 'Louisiana', location_type: :state },
  { name: 'Maine', location_type: :state },
  { name: 'Maryland', location_type: :state },
  { name: 'Massachusetts', location_type: :state },
  { name: 'Michigan', location_type: :state },
  { name: 'Minnesota', location_type: :state },
  { name: 'Mississippi', location_type: :state },
  { name: 'Missouri', location_type: :state },
  { name: 'Montana', location_type: :state },
  { name: 'Nebraska', location_type: :state },
  { name: 'Nevada', location_type: :state },
  { name: 'New Hampshire', location_type: :state },
  { name: 'New Jersey', location_type: :state },
  { name: 'New Mexico', location_type: :state },
  { name: 'New York', location_type: :state },
  { name: 'North Carolina', location_type: :state },
  { name: 'North Dakota', location_type: :state },
  { name: 'Ohio', location_type: :state },
  { name: 'Oklahoma', location_type: :state },
  { name: 'Oregon', location_type: :state },
  { name: 'Pennsylvania', location_type: :state },
  { name: 'Rhode Island', location_type: :state },
  { name: 'South Carolina', location_type: :state },
  { name: 'South Dakota', location_type: :state },
  { name: 'Tennessee', location_type: :state },
  { name: 'Texas', location_type: :state },
  { name: 'Utah', location_type: :state },
  { name: 'Vermont', location_type: :state },
  { name: 'Virginia', location_type: :state },
  { name: 'Washington', location_type: :state },
  { name: 'West Virginia', location_type: :state },
  { name: 'Wisconsin', location_type: :state },
  { name: 'Wyoming', location_type: :state },
])

puts "Creating Entities"
Entity.create([
  { name: 'SupportNow', website_url: 'https://supportnow.org', contact_email: '', contact_phone: '' },
  { name: 'Team Luke Hope for Minds', website_url: 'https://teamlukehopeforminds.org/', contact_email: 'chelsea@teamlukehopeforminds.org', contact_phone: '512-845-1466' },
  { name: 'Project Sweet Peas', website_url: 'https://www.projectsweetpeas.com/', contact_email: 'Info@ProjectSweetPeas.com', contact_phone: '' },
  { name: 'HealingStrong', website_url: 'https://healingstrong.org/', contact_email: 'help@healingstrong.org', contact_phone: '' },
  { name: 'Family Support Network of Central Carolina', website_url: 'https://www.fsncc.org/', contact_email: 'support@fsncc.org', contact_phone: '336-832-6507' },
  { name: 'Monkey in My Chair', website_url: 'https://www.monkeyinmychair.org/', contact_email: '', contact_phone: '785-515-2211' }
])

puts "Creating Edge Entities"
Entity.create([
  { name: 'w/o Website', website_url: '', contact_email: '', contact_phone: '' },
  { name: 'w/ Facebook Profile', social_profiles_attributes: [{ brand: 'facebook', url: 'https://www.facebook.com/SupportNowOrg' }] },
  { name: 'w/ Twitter Profile', social_profiles_attributes: [{ brand: 'twitter', url: 'https://twitter.com/SupportNowOrg' }] },
  { name: 'w/ Instagram Profile', social_profiles_attributes: [{ brand: 'instagram', url: 'https://www.instagram.com/SupportNowOrg' }] },
  { 
    name: 'w/ All Profiles', social_profiles_attributes: [
      { brand: 'facebook', url: 'https://www.facebook.com/SupportNowOrg' },
      { brand: 'twitter', url: 'https://twitter.com/SupportNowOrg' },
      { brand: 'instagram', url: 'https://www.instagram.com/SupportNowOrg' },
      { brand: 'linkedin', url: 'https://www.linkedin.com/company/SupportNowOrg' },
      { brand: 'youtube', url: 'https://www.youtube.com/channel/SupportNowOrg' },
      { brand: 'pinterest', url: 'https://www.pinterest.com/SupportNowOrg' },
      { brand: 'tiktok', url: 'https://www.tiktok.com/@SupportNowOrg' },
    ] 
  }
])

puts "Entity Associations"
Entity.all.each do |entity|
  entity.topics << Topic.all.sample((0..5).to_a.sample)
  entity.locations << Location.all.sample((0..5).to_a.sample)
end

Post.create([
  { name: 'User Roles', content: "Admin: SupportNow staff who are responsible for maintaining the product and organization.<br>Organizers: Individuals who manage Workspaces and Campaigns.<br>Beneficiaries: The individual who receives funds from a Workspace.<br>Supporters: Individuals who chip in to help via acts of service, such as: Donations, Meals, To-todos, and more." },
  { name: 'Social Capital', content: "Social Capital is the value that comes from relationships and networks. It is the currency of trust, goodwill, and reciprocity. It is the glue that holds communities together. It is the foundation of SupportNow." }
])

puts "Create Task Types"
TaskType.create([
  { name: 'Meals',             position: 1 },
  { name: 'Transportation',    position: 2 },
  { name: 'Errands',           position: 3 },
  { name: 'Pet Care',          position: 4 },
  { name: 'Inside the House',  position: 5 },
  { name: 'Outside the House', position: 6 },
  { name: 'Child Care',        position: 7 },
  { name: 'Prayer',            position: 8 },
  { name: 'Other',             position: 9 },
])

puts "Create Task Lists"
TaskList.create!([
  {
    name: 'What to Do When A Loved One Passes',
    listable_type: 'Workspace',
    created_by: User.first,
    tasks_attributes: [
      { name: 'Notify Family and Friends',  task_type_id: 1, position: 1 },
      { name: 'Contact Funeral Home',       task_type_id: 2, position: 2 },
      { name: 'Arrange for Transportation', task_type_id: 3, position: 3 },
    ]
  },
  {
    name: 'Preparing for a Major Surgery of an Adult',
    listable_type: 'Workspace',
    created_by: User.first,
    tasks_attributes: [
      { name: 'Notify Family and Friends',  task_type_id: 1, position: 1 },
      { name: 'Contact Hospital',           task_type_id: 2, position: 2 },
      { name: 'Arrange for Transportation', task_type_id: 3, position: 3 },
    ]
  },
  {
    name: 'Preparing for a Major Surgery of a Child',
    listable_type: 'Workspace',
    created_by: User.first,
    tasks_attributes: [
      { name: 'Notify Family and Friends',  task_type_id: 1, position: 1 },
      { name: 'Contact Hospital',           task_type_id: 2, position: 2 },
      { name: 'Arrange for Transportation', task_type_id: 3, position: 3 },
      { name: 'Arrange for Child Care',     task_type_id: 4, position: 4 },
      { name: 'Arrange for Pet Care',       task_type_id: 5, position: 5 },
      { name: 'Arrange for Meals',          task_type_id: 6, position: 6 },
    ]
  },
  {
    name: 'How to Babyproof Your House',
    listable_type: 'Workspace',
    created_by: User.first,
    tasks_attributes: [
      { name: 'Put away sharp objects',     task_type_id: 1, position: 1 },
      { name: 'Put away cleaning supplies', task_type_id: 2, position: 2 },
      { name: 'Put away medications',       task_type_id: 3, position: 3 },
      { name: 'Put away small objects',     task_type_id: 4, position: 4 },
      { name: 'Put away cords',             task_type_id: 5, position: 5 },
    ]
  },
])

puts "Create Capabilities"
Capability.create!([
  { name: "To-dos",      visibility: 0, applies_to: ['workspace'], is_enabled: true, position: 1 },
  { name: "Messages",    visibility: 0, applies_to: ['workspace'], is_enabled: true, position: 2 },
  { name: "Giving",      visibility: 0, applies_to: ['workspace'], is_enabled: true, position: 3 },
  { name: "Meals",       visibility: 0, applies_to: ['workspace'], is_enabled: true, position: 4 },
  { name: "Grants",      visibility: 0, applies_to: ['workspace'], is_enabled: true, position: 5 },
  { name: "Events",      visibility: 0, applies_to: ['workspace'], is_enabled: true, position: 6 },
  { name: "Memories",    visibility: 0, applies_to: ['workspace'], is_enabled: true, position: 7 },
  { name: "Marketplace", visibility: 0, applies_to: ['workspace'], is_enabled: true, position: 8 },
])

Group.create([
  { name: 'Family', position: 1, workspace: nil, group_type: :default },
  { name: 'Friends', position: 2, workspace: nil, group_type: :default },
  { name: 'Coworkers', position: 3, workspace: nil, group_type: :default },
])

puts "Create Campaigns"
Campaign.create!([
  { name: 'Primary Template', visibility: 'public', created_by: User.first, skip_workspace: true },
  { name: 'Authenticated (visibility) Campaign', visibility: 'authenticated', created_by: User.first },
  { name: 'Public (visibility) Campaign', visibility: 'public', created_by: User.first },
  { 
    name: 'Private (visibility) Campaign', 
    visibility: 'private', 
    created_by: User.first, 
    subordinates_attributes: [
      { name: 'First Campaign', visibility: 'private', created_by: User.first },
      { name: 'Second Campaign', visibility: 'public', created_by: User.first },
    ]
  },
  {
    name: 'Rowan Scans',
    created_by: User.second,
  }
])

Campaign.create([
  { name: 'SupportNow Organizers', visibility: 'public', created_by: User.second },
  { name: 'SupportNow Beneficiaries', visibility: 'public', created_by: User.second },
])

puts "Create Tasks for Campaigns"
Campaign.all.each do |campaign|
  task_list = campaign.task_lists.create(
    name: "Specific Tasks for #{campaign.name}",
  )

  TaskType.all.each do |task_type|
    (2..6).to_a.sample.times do 
      task_list.tasks.create(
        taskable:    campaign,
        task_list:   task_list,
        task_type:   task_type,
        name:        "#{task_type.name}",
        description: "This is a description for #{task_type.name}",
        created_by:  User.first,
        start_at:    (-5..0).to_a.sample.days.from_now,
      )
    end
  end
end

User.all.each do |user|
  user.reminders.create([
    { name: 'Check on Progress',  remindable: Campaign.first, remind_at: 1.week.from_now },
    { name: "Mom's Birthday",     remindable: user,           remind_at: 1.week.from_now },
    { name: "Dad's Birthday",     remindable: user,           remind_at: 12.weeks.from_now },
    { name: "Grandma's Passing",  remindable: user,           remind_at: 30.weeks.from_now, description: 'Check on dad.' },
  ])
end

puts "====================="
puts "Users Count: #{User.count}"
puts "Chats Count: #{Chat.count}"
puts "Messages Count: #{Message.count}"
puts "Topics Count: #{Topic.count}"
puts "Locations Count: #{Location.count}"
puts "Entities Count: #{Entity.count}"
puts "Posts Count: #{Post.count}"
puts "Task Types Count: #{TaskType.count}"
puts "Workspace Count: #{Workspace.count}"
puts "Campaigns Count: #{Campaign.count}"
puts "Groups Count: #{Group.count}"
puts "Pathways Count: #{Pathway.count}"
puts "Tasks Count: #{Task.count}"
puts "Task Lists Count: #{TaskList.count}"
puts "====================="

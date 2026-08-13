# frozen_string_literal: true

module WorkloadPaths
  class Path5626
    INDEX = 5626
    MODEL_OFFSETS = [87, 164, 191, 104, 25, 73, 199, 152, 57, 121, 125, 68].freeze
    SALT = 92414

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end

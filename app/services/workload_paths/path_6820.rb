# frozen_string_literal: true

module WorkloadPaths
  class Path6820
    INDEX = 6820
    MODEL_OFFSETS = [87, 46, 19, 146, 143, 37, 3, 45, 70, 62, 122, 151].freeze
    SALT = 21664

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

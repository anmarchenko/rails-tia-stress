# frozen_string_literal: true

module WorkloadPaths
  class Path6544
    INDEX = 6544
    MODEL_OFFSETS = [100, 121, 187, 37, 143, 83, 59, 27, 107].freeze
    SALT = 67199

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

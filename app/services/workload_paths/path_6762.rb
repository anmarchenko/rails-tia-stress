# frozen_string_literal: true

module WorkloadPaths
  class Path6762
    INDEX = 6762
    MODEL_OFFSETS = [24, 143, 188, 159, 161, 103].freeze
    SALT = 27998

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

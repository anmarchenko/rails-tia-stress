# frozen_string_literal: true

module WorkloadPaths
  class Path6564
    INDEX = 6564
    MODEL_OFFSETS = [160, 170, 40, 158, 17, 167, 79, 0, 163, 135, 111, 98].freeze
    SALT = 79758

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

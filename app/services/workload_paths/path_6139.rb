# frozen_string_literal: true

module WorkloadPaths
  class Path6139
    INDEX = 6139
    MODEL_OFFSETS = [4, 138, 143, 181, 88, 19, 74, 99, 0, 83].freeze
    SALT = 53614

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

# frozen_string_literal: true

module WorkloadPaths
  class Path6963
    INDEX = 6963
    MODEL_OFFSETS = [103, 162, 151, 48, 20, 44, 51, 67, 187, 97, 149, 37].freeze
    SALT = 19209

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

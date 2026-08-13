# frozen_string_literal: true

module WorkloadPaths
  class Path6002
    INDEX = 6002
    MODEL_OFFSETS = [107, 9, 1, 3, 87, 88, 78].freeze
    SALT = 85009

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

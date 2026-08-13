# frozen_string_literal: true

module WorkloadPaths
  class Path3219
    INDEX = 3219
    MODEL_OFFSETS = [146, 18, 10, 169, 157, 37, 162, 143, 12, 151].freeze
    SALT = 49005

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

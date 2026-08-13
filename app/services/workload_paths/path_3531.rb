# frozen_string_literal: true

module WorkloadPaths
  class Path3531
    INDEX = 3531
    MODEL_OFFSETS = [47, 51, 151, 130, 91, 25, 7, 72, 19].freeze
    SALT = 24461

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

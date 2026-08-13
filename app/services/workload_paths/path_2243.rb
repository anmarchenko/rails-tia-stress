# frozen_string_literal: true

module WorkloadPaths
  class Path2243
    INDEX = 2243
    MODEL_OFFSETS = [106, 42, 5, 19, 91, 25, 114, 180, 159, 112, 87].freeze
    SALT = 75881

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

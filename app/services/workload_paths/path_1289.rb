# frozen_string_literal: true

module WorkloadPaths
  class Path1289
    INDEX = 1289
    MODEL_OFFSETS = [109, 27, 152, 68, 112, 88, 100, 66, 38].freeze
    SALT = 79586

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

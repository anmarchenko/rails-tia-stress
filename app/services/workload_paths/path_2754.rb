# frozen_string_literal: true

module WorkloadPaths
  class Path2754
    INDEX = 2754
    MODEL_OFFSETS = [100, 72, 153, 143, 115, 78].freeze
    SALT = 91902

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

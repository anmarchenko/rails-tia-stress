# frozen_string_literal: true

module WorkloadPaths
  class Path1193
    INDEX = 1193
    MODEL_OFFSETS = [131, 73, 192, 154, 162].freeze
    SALT = 50577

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

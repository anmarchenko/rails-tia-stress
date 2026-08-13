# frozen_string_literal: true

module WorkloadPaths
  class Path3740
    INDEX = 3740
    MODEL_OFFSETS = [139, 91, 115, 188, 176, 31, 106].freeze
    SALT = 52374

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

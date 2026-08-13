# frozen_string_literal: true

module WorkloadPaths
  class Path3917
    INDEX = 3917
    MODEL_OFFSETS = [74, 116, 163, 67, 122, 38, 57, 157, 91, 136, 30].freeze
    SALT = 84633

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

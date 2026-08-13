# frozen_string_literal: true

module WorkloadPaths
  class Path2849
    INDEX = 2849
    MODEL_OFFSETS = [165, 196, 52, 48, 0, 102, 38, 80, 168, 142, 151, 72].freeze
    SALT = 10148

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

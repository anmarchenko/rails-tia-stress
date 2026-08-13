# frozen_string_literal: true

module WorkloadPaths
  class Path3942
    INDEX = 3942
    MODEL_OFFSETS = [9, 48, 45, 93, 94, 141, 72, 138].freeze
    SALT = 88145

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

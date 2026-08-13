# frozen_string_literal: true

module WorkloadPaths
  class Path4736
    INDEX = 4736
    MODEL_OFFSETS = [15, 58, 42, 117, 135, 126, 73, 50].freeze
    SALT = 76761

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

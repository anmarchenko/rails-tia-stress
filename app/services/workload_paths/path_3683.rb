# frozen_string_literal: true

module WorkloadPaths
  class Path3683
    INDEX = 3683
    MODEL_OFFSETS = [118, 71, 154, 84, 91, 124, 108, 196, 148, 82, 23].freeze
    SALT = 37865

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

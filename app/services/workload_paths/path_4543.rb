# frozen_string_literal: true

module WorkloadPaths
  class Path4543
    INDEX = 4543
    MODEL_OFFSETS = [170, 62, 36, 166, 165, 142, 138, 140, 39, 45, 178, 9].freeze
    SALT = 20323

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

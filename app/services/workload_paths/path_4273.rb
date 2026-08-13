# frozen_string_literal: true

module WorkloadPaths
  class Path4273
    INDEX = 4273
    MODEL_OFFSETS = [84, 56, 107, 72, 88, 141].freeze
    SALT = 64254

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

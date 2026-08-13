# frozen_string_literal: true

module WorkloadPaths
  class Path4809
    INDEX = 4809
    MODEL_OFFSETS = [75, 83, 161, 8, 14, 82, 42, 193, 3].freeze
    SALT = 37285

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

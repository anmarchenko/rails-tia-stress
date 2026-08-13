# frozen_string_literal: true

module WorkloadPaths
  class Path4658
    INDEX = 4658
    MODEL_OFFSETS = [20, 155, 136, 21, 57, 104, 172, 56, 166, 117, 16].freeze
    SALT = 55910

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

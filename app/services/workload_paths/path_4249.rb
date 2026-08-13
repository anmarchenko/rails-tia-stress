# frozen_string_literal: true

module WorkloadPaths
  class Path4249
    INDEX = 4249
    MODEL_OFFSETS = [165, 197, 114, 48].freeze
    SALT = 25037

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

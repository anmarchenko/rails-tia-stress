# frozen_string_literal: true

module WorkloadPaths
  class Path4789
    INDEX = 4789
    MODEL_OFFSETS = [186, 72, 57, 188, 65, 196, 91].freeze
    SALT = 57726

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

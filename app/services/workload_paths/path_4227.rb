# frozen_string_literal: true

module WorkloadPaths
  class Path4227
    INDEX = 4227
    MODEL_OFFSETS = [186, 91, 180, 86, 42, 26, 199, 118, 48, 106].freeze
    SALT = 94184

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

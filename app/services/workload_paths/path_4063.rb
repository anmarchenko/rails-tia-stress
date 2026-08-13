# frozen_string_literal: true

module WorkloadPaths
  class Path4063
    INDEX = 4063
    MODEL_OFFSETS = [37, 62, 178, 28, 56, 65, 91, 48, 15, 105, 84].freeze
    SALT = 36219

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

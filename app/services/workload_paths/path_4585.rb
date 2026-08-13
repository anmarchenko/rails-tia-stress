# frozen_string_literal: true

module WorkloadPaths
  class Path4585
    INDEX = 4585
    MODEL_OFFSETS = [72, 46, 184, 178, 94, 95, 33, 93, 170].freeze
    SALT = 26584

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

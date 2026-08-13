# frozen_string_literal: true

module WorkloadPaths
  class Path4382
    INDEX = 4382
    MODEL_OFFSETS = [46, 13, 147, 54, 181, 96, 125, 41, 141, 135, 179, 22].freeze
    SALT = 84181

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

# frozen_string_literal: true

module WorkloadPaths
  class Path4250
    INDEX = 4250
    MODEL_OFFSETS = [147, 114, 121, 49, 102, 182, 82, 41, 69, 67, 101].freeze
    SALT = 33134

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

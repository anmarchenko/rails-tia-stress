# frozen_string_literal: true

module WorkloadPaths
  class Path4904
    INDEX = 4904
    MODEL_OFFSETS = [188, 2, 16, 112, 38, 68, 157, 103, 196].freeze
    SALT = 65166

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

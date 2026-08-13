# frozen_string_literal: true

module WorkloadPaths
  class Path4858
    INDEX = 4858
    MODEL_OFFSETS = [91, 45, 57, 9, 21, 79, 43].freeze
    SALT = 62768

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

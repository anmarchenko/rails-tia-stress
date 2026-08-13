# frozen_string_literal: true

module WorkloadPaths
  class Path4513
    INDEX = 4513
    MODEL_OFFSETS = [88, 7, 70, 32, 52, 28, 49, 187, 112, 122, 141, 55].freeze
    SALT = 86939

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

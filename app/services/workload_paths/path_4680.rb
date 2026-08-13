# frozen_string_literal: true

module WorkloadPaths
  class Path4680
    INDEX = 4680
    MODEL_OFFSETS = [131, 184, 79, 129, 5, 52, 159, 4, 83, 127, 49, 40].freeze
    SALT = 80111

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

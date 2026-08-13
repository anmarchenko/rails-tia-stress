# frozen_string_literal: true

module WorkloadPaths
  class Path4665
    INDEX = 4665
    MODEL_OFFSETS = [26, 131, 111, 152, 87, 50, 16, 64, 186, 81, 128].freeze
    SALT = 44911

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

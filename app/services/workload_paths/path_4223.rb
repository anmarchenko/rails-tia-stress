# frozen_string_literal: true

module WorkloadPaths
  class Path4223
    INDEX = 4223
    MODEL_OFFSETS = [90, 96, 140, 148, 162, 21, 156, 22, 83, 71, 126, 117].freeze
    SALT = 25089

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

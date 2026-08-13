# frozen_string_literal: true

module WorkloadPaths
  class Path4182
    INDEX = 4182
    MODEL_OFFSETS = [11, 173, 162, 52, 94, 181, 100, 83, 196, 156, 49, 32].freeze
    SALT = 14482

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

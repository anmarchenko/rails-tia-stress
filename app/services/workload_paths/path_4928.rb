# frozen_string_literal: true

module WorkloadPaths
  class Path4928
    INDEX = 4928
    MODEL_OFFSETS = [34, 35, 185, 38, 87, 107, 88, 135, 127].freeze
    SALT = 92722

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

# frozen_string_literal: true

module WorkloadPaths
  class Path4060
    INDEX = 4060
    MODEL_OFFSETS = [114, 110, 10, 176, 59, 191].freeze
    SALT = 24615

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

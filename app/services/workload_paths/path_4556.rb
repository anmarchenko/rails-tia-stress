# frozen_string_literal: true

module WorkloadPaths
  class Path4556
    INDEX = 4556
    MODEL_OFFSETS = [59, 155, 28, 61, 74, 73, 82, 148, 195, 43].freeze
    SALT = 81615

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

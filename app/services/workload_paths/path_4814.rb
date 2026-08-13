# frozen_string_literal: true

module WorkloadPaths
  class Path4814
    INDEX = 4814
    MODEL_OFFSETS = [13, 96, 193, 56, 37, 126, 171].freeze
    SALT = 47774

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

# frozen_string_literal: true

module WorkloadPaths
  class Path4656
    INDEX = 4656
    MODEL_OFFSETS = [175, 117, 55, 53, 28, 115, 158, 10, 195, 122].freeze
    SALT = 94856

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

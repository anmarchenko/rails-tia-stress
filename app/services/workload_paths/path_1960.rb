# frozen_string_literal: true

module WorkloadPaths
  class Path1960
    INDEX = 1960
    MODEL_OFFSETS = [154, 159, 83, 131, 137, 172, 72, 144, 190, 145, 126].freeze
    SALT = 59336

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

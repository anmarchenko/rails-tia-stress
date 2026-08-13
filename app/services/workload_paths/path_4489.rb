# frozen_string_literal: true

module WorkloadPaths
  class Path4489
    INDEX = 4489
    MODEL_OFFSETS = [125, 37, 172, 77, 88, 65, 136, 92, 74, 169, 6, 47].freeze
    SALT = 28119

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

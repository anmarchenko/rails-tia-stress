# frozen_string_literal: true

module WorkloadPaths
  class Path2770
    INDEX = 2770
    MODEL_OFFSETS = [145, 136, 17, 144, 169, 10].freeze
    SALT = 47659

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

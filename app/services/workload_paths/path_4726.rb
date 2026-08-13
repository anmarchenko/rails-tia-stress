# frozen_string_literal: true

module WorkloadPaths
  class Path4726
    INDEX = 4726
    MODEL_OFFSETS = [49, 125, 64, 146, 39, 17, 158, 186, 43, 27].freeze
    SALT = 65029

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

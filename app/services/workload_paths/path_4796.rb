# frozen_string_literal: true

module WorkloadPaths
  class Path4796
    INDEX = 4796
    MODEL_OFFSETS = [59, 154, 195, 177].freeze
    SALT = 93788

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

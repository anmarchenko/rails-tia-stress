# frozen_string_literal: true

module WorkloadPaths
  class Path3486
    INDEX = 3486
    MODEL_OFFSETS = [85, 169, 173, 198, 33, 12, 189, 71, 125, 188, 80, 117].freeze
    SALT = 41773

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

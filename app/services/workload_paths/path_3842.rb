# frozen_string_literal: true

module WorkloadPaths
  class Path3842
    INDEX = 3842
    MODEL_OFFSETS = [2, 186, 30, 104, 41, 65, 171, 144, 105, 181].freeze
    SALT = 64403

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
